From: "devusb" <devusb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: sunshine
Date: Sun, 19 Jan 2025 18:52:42 +0000
Message-ID: <375131.c2600979418@nixpkgs.nixlore.dev>
In-Reply-To: <375131@nixpkgs.nixlore.dev>
References: <375131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/375131#issuecomment-2600979418
X-GitHub-Login: devusb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can pin `boost` to `boost186` for now -- working on a bump to latest stable Sunshine that works with 1.87.
Override `sunshine` as

```
pkgs.sunshine.override {
   boost = pkgs.boost186;
};
```
