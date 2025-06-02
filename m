From: "kahlstrm" <kahlstrm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: mdatp
Date: Mon, 02 Jun 2025 06:40:28 +0000
Message-ID: <348654.c2929045947@nixpkgs.nixlore.dev>
In-Reply-To: <348654@nixpkgs.nixlore.dev>
References: <348654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/348654#issuecomment-2929045947
X-GitHub-Login: kahlstrm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, thanks for the excellent efforts @twoolie and @epetousis, I can confirm that this is working 🎉. I made yet another fork of this under my employer's [GitHub org](https://github.com/nitorcreations/nix-mdatp), where I applied the following changes:
- Update and change the original source to point to Ubuntu microsoft repos, as other MDM related packages such as `intune-portal` use that, and there are no Debian packages for those.
- Add further installation instructions to the `README.md`
- Fixed the shell completions
And now I get:
```sh
~ » mdatp health --field healthy
true
```
