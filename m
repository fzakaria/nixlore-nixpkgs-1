From: "devurandom" <devurandom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdePackages.kdepim-runtime: build with libetebase
Date: Tue, 30 Jul 2024 08:43:20 +0000
Message-ID: <331037.c2257804765@nixpkgs.nixlore.dev>
In-Reply-To: <331037@nixpkgs.nixlore.dev>
References: <331037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331037#issuecomment-2257804765
X-GitHub-Login: devurandom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks!

> CC @devurandom for testing.

How would I do this?  Add [K900:kdepim-etesync](https://github.com/K900/nixpkgs/tree/kdepim-etesync) as an input to my flake and then switch the Akonadi-related packages in my `environment.systemPackages` from the NixOS-24.05 to the K900 input?
