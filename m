From: "no-ej" <no-ej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: yt-dlp: impersonation with curl-cffi not working (again?)
Date: Wed, 01 Oct 2025 21:05:19 +0000
Message-ID: <402179.c3358130664@nixpkgs.nixlore.dev>
In-Reply-To: <402179@nixpkgs.nixlore.dev>
References: <402179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/402179#issuecomment-3358130664
X-GitHub-Login: no-ej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> are you using nixpkgs-unstable or some other version?

No, stable 25.05

> I do not use that feature and have not planned to really support it

Every single download gets this warning
```
WARNING: The extractor specified to use impersonation for this download, but no impersonate target is available. If you encounter errors, then see  https://github.com/yt-dlp/yt-dlp#impersonation  for information on installing the required dependencies

```
Youtube has been increasingly trying to prevent any software outside of browsers to work. This is no longer a nice-to-have feature, it is going to be a requirement very soon apparently.
