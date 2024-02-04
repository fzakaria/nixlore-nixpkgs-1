From: "camillemndn" <camillemndn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefoxpwa: init at 2.11.1
Date: Sun, 04 Feb 2024 20:04:35 +0000
Message-ID: <263404.c1925898867@nixpkgs.nixlore.dev>
In-Reply-To: <263404@nixpkgs.nixlore.dev>
References: <263404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263404#issuecomment-1925898867
X-GitHub-Login: camillemndn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@filips123 Hi, I will wrap the ```firefoxpwa-connector``` as well. Maybe there is a way to use directly the wrapped version of Firefox as runtime?

In NixOS, the updates are done by opening PRs in this repository. There are bots (@r-ryantm) to automate this, and script like ```nix-update```.

Exactly, one only need to add these two options to be ready to go, that's what's great about NixOS!

I am working to incorporate your new feature ```firefoxpwa runtime patch```. Thank you!
