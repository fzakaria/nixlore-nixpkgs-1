From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.textual: refactor
Date: Tue, 19 Mar 2024 19:08:02 +0000
Message-ID: <296248.r1947145408@nixpkgs.nixlore.dev>
In-Reply-To: <296248@nixpkgs.nixlore.dev>
References: <296248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296248#pullrequestreview-1947145408
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Dooit works for me, still. Llama packages and textual-paint both appear broken on darwin on master so can ignore those failures. Should probably just mark them broken if darwin. 

```bash
Traceback (most recent call last):
  File "/nix/store/vlyfykywav0mbfm20ra960a5ja1pf56i-python3.11-llama-index-core-0.10.18/lib/python3.11/site-packages/llama_index/core/utils.py", line 60, in __init__
    nltk.data.find("corpora/stopwords", paths=[self._nltk_data_dir])
  File "/nix/store/vr3slm4y75802y93mgxixs7v0yawk6yq-python3.11-nltk-3.8.1/lib/python3.11/site-packages/nltk/data.py", line 583, in find
    raise LookupError(resource_not_found)
LookupError:
**********************************************************************
  Resource stopwords not found.
  Please use the NLTK Downloader to obtain the resource:

  >>> import nltk
  >>> nltk.download('stopwords')

  For more information see: https://www.nltk.org/data.html

  Attempted to load corpora/stopwords

  Searched in:
    - '/nix/store/vlyfykywav0mbfm20ra960a5ja1pf56i-python3.11-llama-index-core-0.10.18/lib/python3.11/site-packages/llama_index/core/_static/nltk_cache'
**********************************************************************
```

Reviewed-by: khaneliman <khaneliman@users.noreply.github.com>
