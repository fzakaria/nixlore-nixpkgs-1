From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] valkey: 8.0.3 -> 8.1.2
Date: Thu, 24 Apr 2025 13:16:24 +0000
Message-ID: <401336.c2827601851@nixpkgs.nixlore.dev>
In-Reply-To: <401336@nixpkgs.nixlore.dev>
References: <401336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401336#issuecomment-2827601851
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The rebuild count is likely caused by 1c1e56fb1644fc1411bb9236d747d885e7200d32 and one of the python dep. That means this does not need to go into `staging-24.11` and can target `release-24.11`.
