From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] grayjay: init at 5
Date: Sat, 28 Dec 2024 18:34:15 +0000
Message-ID: <368427.c2564398506@nixpkgs.nixlore.dev>
In-Reply-To: <368427@nixpkgs.nixlore.dev>
References: <368427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368427#issuecomment-2564398506
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the fetcher is currently failing due to an issue with one of the submodules. I'm bumping into https://github.com/git-lfs/git-lfs/issues/5511: https://gitlab.futo.org/videostreaming/JustCef/-/tree/master/prebuilt?ref_type=heads

```log
Grayjay.Desktop> remote: Enumerating objects: 38, done.
Grayjay.Desktop> remote: Counting objects: 100% (38/38), done.
Grayjay.Desktop> remote: Compressing objects: 100% (20/20), done.
Grayjay.Desktop> remote: Total 20 (delta 15), reused 5 (delta 0), pack-reused 0 (from 0)
Grayjay.Desktop> Unpacking objects: 100% (20/20), 1.99 KiB | 290.00 KiB/s, done.
Grayjay.Desktop> From https://gitlab.futo.org/videostreaming/JustCef
Grayjay.Desktop>  * branch            56f844fee7b8d26becbf94d4701e40ba7cd280d5 -> FETCH_HEAD
Grayjay.Desktop> https://git-lfs.github.com/spec/v1 is not a valid attribute name: prebuilt/.gitattributes:1
Grayjay.Desktop> sha256:c1053553fbff49e3bc136efcf3612ab3639baec7914fa407472a8e74b440ff4d is not a valid attribute name: prebuilt/.gitattributes:2
Grayjay.Desktop> https://git-lfs.github.com/spec/v1 is not a valid attribute name: prebuilt/.gitattributes:1
Grayjay.Desktop> sha256:c1053553fbff49e3bc136efcf3612ab3639baec7914fa407472a8e74b440ff4d is not a valid attribute name: prebuilt/.gitattributes:2
Grayjay.Desktop> https://git-lfs.github.com/spec/v1 is not a valid attribute name: prebuilt/.gitattributes:1
Grayjay.Desktop> sha256:c1053553fbff49e3bc136efcf3612ab3639baec7914fa407472a8e74b440ff4d is not a valid attribute name: prebuilt/.gitattributes:2
Grayjay.Desktop> https://git-lfs.github.com/spec/v1 is not a valid attribute name: prebuilt/.gitattributes:1
Grayjay.Desktop> sha256:c1053553fbff49e3bc136efcf3612ab3639baec7914fa407472a8e74b440ff4d is not a valid attribute name: prebuilt/.gitattributes:2
Grayjay.Desktop> https://git-lfs.github.com/spec/v1 is not a valid attribute name: prebuilt/.gitattributes:1
Grayjay.Desktop> sha256:c1053553fbff49e3bc136efcf3612ab3639baec7914fa407472a8e74b440ff4d is not a valid attribute name: prebuilt/.gitattributes:2
```

I've contacted upstream; I'll keep you posted on any responses I might get.
