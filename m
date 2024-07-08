From: "devusb" <devusb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] awscli2: pin python311
Date: Mon, 08 Jul 2024 16:19:43 +0000
Message-ID: <325207.c2214585386@nixpkgs.nixlore.dev>
In-Reply-To: <325207@nixpkgs.nixlore.dev>
References: <325207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325207#issuecomment-2214585386
X-GitHub-Login: devusb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This hasn't made it to `nixos-unstable` or `nixpkgs-unstable` yet -- you can watch the progress of this PR to various channels [here](https://nixpk.gs/pr-tracker.html?pr=325207).

In the meantime, you could override the python version with something like
```
pkgs.awscli2.override {
  python3 = pkgs.python311;
};
```
