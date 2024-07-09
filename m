From: "pinpox" <pinpox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Entire ente.io stack
Date: Tue, 09 Jul 2024 12:08:19 +0000
Message-ID: <292641.c2217473419@nixpkgs.nixlore.dev>
In-Reply-To: <292641@nixpkgs.nixlore.dev>
References: <292641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292641#issuecomment-2217473419
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have packaged the front-end (ente-web) here: https://github.com/NixOS/nixpkgs/pull/325824
The package works as expected, but is dependant on the new yarn hooks in https://github.com/NixOS/nixpkgs/pull/318015 and therefore marked as draft PR.

When https://github.com/NixOS/nixpkgs/pull/318015 gets merged, I will rebase my PR against nixpkgs master.
