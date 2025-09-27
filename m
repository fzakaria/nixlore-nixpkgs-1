From: "onurbbr" <onurbbr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: atlassian-cli: unable to install package
Date: Sat, 27 Sep 2025 15:21:59 +0000
Message-ID: <419539.c3341856296@nixpkgs.nixlore.dev>
In-Reply-To: <419539@nixpkgs.nixlore.dev>
References: <419539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/419539#issuecomment-3341856296
X-GitHub-Login: onurbbr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I am also not able to install it in NixOS.
> > Maybe [this install guide](https://developer.atlassian.com/cloud/acli/guides/install-linux/) is helpful to update the nix-file?
>
> I'm not sure whether `atlassian-cli` and `acli` refer to the same package. The latest version of `acli` is `1.3.4`, while `atlassian-cli` is already at` 9.6.0` in nixpkgs. If they are different, we should init `acli` first and then drop this one.

You're right. I think these are different packages. My research shows that this appears in Nix, but the official Atlassian CLI (acli) version is currently 1.3.4. The official website is also not the same as the one on Nix's (Packages) page. I think you need to drop this one. The download link is available on the official website. I think the packaging is a bit confusing.

NixOS Packages:
https://github.com/user-attachments/assets/dd555bc8-cd6c-49a5-90e1-49719be0f848

acli from [Atlassian Developer Website](https://developer.atlassian.com/cloud/acli/guides/install-linux):
https://github.com/user-attachments/assets/263d0eb5-4315-425d-a771-748b3bfa4e7f
