From: "hughobrien" <hughobrien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openai-whisper-cpp: 1.5.2 -> 1.5.4
Date: Tue, 09 Jan 2024 18:43:42 +0000
Message-ID: <279854.c1883593377@nixpkgs.nixlore.dev>
In-Reply-To: <279854@nixpkgs.nixlore.dev>
References: <279854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279854#issuecomment-1883593377
X-GitHub-Login: hughobrien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here: https://github.com/ggerganov/whisper.cpp/blob/c46886f5991b0119db5eee76ad75e3801b240e7f/models/download-ggml-model.sh#L60

The current commit is failing with
```
       > applying patch /nix/store/v011mv5sspcjs7j631hdrdbjpg5cn6bv-download-models.patch
       > patching file models/download-ggml-model.sh
       > patch: **** malformed patch at line 21:  models=(
```
Patch files are not so easy to edit due to the metadata needing updating also. If you regenerate it it should work.
