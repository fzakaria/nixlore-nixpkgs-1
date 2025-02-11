From: "dgengtek" <dgengtek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: salt version override on channel 24.05
Date: Tue, 11 Feb 2025 20:25:26 +0000
Message-ID: <319613.c2651991239@nixpkgs.nixlore.dev>
In-Reply-To: <319613@nixpkgs.nixlore.dev>
References: <319613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/319613#issuecomment-2651991239
X-GitHub-Login: dgengtek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You are correct. Was pretty new to nix and now I know that an override is not enough when package definitions change. Eg using nixpkgs rev 336eda0d07dc5e2be1f923990ad9fdb6bc8e28e3 works
