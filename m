From: "breakds" <breakds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] temporal-ui-server: init at 2.43.2
Date: Thu, 07 Aug 2025 16:46:23 +0000
Message-ID: <411164.c3164988315@nixpkgs.nixlore.dev>
In-Reply-To: <411164@nixpkgs.nixlore.dev>
References: <411164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411164#issuecomment-3164988315
X-GitHub-Login: breakds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How's this different from taking https://github.com/temporalio/temporal (which we already have in `nixpkgs`) and placing https://github.com/temporalio/ui in front of it?

Do you mean always package the ui when packaging the main temporal server itself? I am ok with either way. This is how I currently run the service(s): https://github.com/breakds/nixos-machines/blob/main/modules/temporal/prod-server.nix

I would like to contribute this back to `nixpkgs`, but it seems that I am stuck on getting the ui submitted.
