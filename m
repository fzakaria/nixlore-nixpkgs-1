From: "kilianar" <kilianar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargo-tauri: 2.1.1 -> 2.2.0
Date: Tue, 07 Jan 2025 13:47:43 +0000
Message-ID: <370500.c2575337513@nixpkgs.nixlore.dev>
In-Reply-To: <370500@nixpkgs.nixlore.dev>
References: <370500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370500#issuecomment-2575337513
X-GitHub-Login: kilianar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree that the updater should be excluded from Tauri apps when packaged in nixpkgs. Given that the updater is a [built-in feature of Tauri](https://v2.tauri.app/plugin/updater/), with standardized configuration values specified in `tauri.conf.json`, would it be feasible to automate its removal in `cargo-tauri.hook`?
