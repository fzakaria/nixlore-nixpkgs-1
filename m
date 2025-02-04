From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mkSettingsOption or mkConfigFileOption
Date: Tue, 04 Feb 2025 03:34:01 +0000
Message-ID: <379148.c2632741814@nixpkgs.nixlore.dev>
In-Reply-To: <379148@nixpkgs.nixlore.dev>
References: <379148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/379148#issuecomment-2632741814
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can think of:
- `apply` to be a generator that converts the contents of the option into the specified type.
- `default` `{ }`
- `description` (admittedly by having to set more attrs like `path` and `reference`)
