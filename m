From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Android Studio with nixpkgs-provided SDK does not work
Date: Sun, 10 Nov 2024 20:43:05 +0000
Message-ID: <355045.c2466910779@nixpkgs.nixlore.dev>
In-Reply-To: <355045@nixpkgs.nixlore.dev>
References: <355045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355045#issuecomment-2466910779
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've figured out again what the exact silliness required to solve this is. You have to open a project first since, for some reason, it shows the SDK path but actually stores it in an individual project's local.properties.

https://github.com/user-attachments/assets/e0d63f45-e3a6-47f6-806c-cd32ba202914
