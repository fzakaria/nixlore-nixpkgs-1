From: "Nabile-Rahmani" <Nabile-Rahmani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ryujinx: archive.org tarball mirror
Date: Sat, 05 Oct 2024 16:35:48 +0000
Message-ID: <346694.c2395111329@nixpkgs.nixlore.dev>
In-Reply-To: <346694@nixpkgs.nixlore.dev>
References: <346694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346694#issuecomment-2395111329
X-GitHub-Login: Nabile-Rahmani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~Sorry, it probably shouldn't auto-close https://github.com/NixOS/nixpkgs/issues/345758 !~~

~~I'm afraid amending the commit would re-trigger expensive CI, someone might want to abort the run (unless that's okay) :/~~

CI failed:

```
       error: access to URI 'https://archive.org/download/ryujinx-5dbba-07e-33e-83c-9047dcbb-701c-9655edbbe-89086.tar/Ryujinx-5dbba07e33e83c9047dcbb701c9655edbbe89086.tar.gz' is forbidden in restricted mode
```
