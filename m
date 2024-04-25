From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openobserve: 0.9.1 -> 0.10.1
Date: Thu, 25 Apr 2024 09:38:15 +0000
Message-ID: <306393.c2076775659@nixpkgs.nixlore.dev>
In-Reply-To: <306393@nixpkgs.nixlore.dev>
References: <306393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306393#issuecomment-2076775659
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@camelpunch you can see failure here

![image](https://github.com/NixOS/nixpkgs/assets/12160/57f114e4-fdec-4cf5-b6ab-f3ef1d7c1147)

https://logs.ofborg.org/?key=nixos/nixpkgs.306393&attempt_id=fc581ad6-5e47-4bf5-a2b0-a0f84cb22597

I've tried locally and test pass for me, so maybe its a flaky test.

trying again 

@GrahamcOfBorg build openobserve
