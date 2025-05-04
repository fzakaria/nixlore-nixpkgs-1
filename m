From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] imaginer: 0.1.3 -> 0.2.2
Date: Sun, 04 May 2025 09:33:51 +0000
Message-ID: <403640.c2849109274@nixpkgs.nixlore.dev>
In-Reply-To: <403640@nixpkgs.nixlore.dev>
References: <403640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403640#issuecomment-2849109274
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
=> ./results/imaginer-x86_64-linux/bin/imaginer 
/nix/store/hahh4nhxrmxaqiwkv3974g3j0225r5kc-imaginer-0.2.2/share/imaginer/imaginer/main.py:308: SyntaxWarning: invalid escape sequence '\w'
  value = re.sub("[^\w\s-]", "", value).strip().lower()
/nix/store/hahh4nhxrmxaqiwkv3974g3j0225r5kc-imaginer-0.2.2/share/imaginer/imaginer/main.py:309: SyntaxWarning: invalid escape sequence '\s'
  return re.sub("[-\s]+", "-", value)
Traceback (most recent call last):
  File "/nix/store/hahh4nhxrmxaqiwkv3974g3j0225r5kc-imaginer-0.2.2/bin/.imaginer-wrapped", line 46, in <module>
    from imaginer import main
  File "/nix/store/hahh4nhxrmxaqiwkv3974g3j0225r5kc-imaginer-0.2.2/share/imaginer/imaginer/main.py", line 29, in <module>
    gi.require_version("Gst", "1.0")
  File "/nix/store/mka09q2a7yrgv6v5xixzw53kqqvr161d-python3.12-pygobject-3.50.0/lib/python3.12/site-packages/gi/__init__.py", line 122, in require_version
    raise ValueError('Namespace %s not available' % namespace)
ValueError: Namespace Gst not available
```
