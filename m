From: "bhankas" <bhankas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocis-bin: init at 5.0.0
Date: Wed, 27 Mar 2024 18:56:06 +0000
Message-ID: <296679.c2023720397@nixpkgs.nixlore.dev>
In-Reply-To: <296679@nixpkgs.nixlore.dev>
References: <296679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296679#issuecomment-2023720397
X-GitHub-Login: bhankas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ramblurr thanks a ton for pointing to the tests, it was indeed super helpful in ironing out the kinks. I've added a test, but since this is unfree package it won't be run by CI nor hydra. It should still be valuable for future module maintenance.

@danth I've learned crapton of systemd-units and nixpkgs from your reviews, thanks for the pointers!

Anyway, I think we are good for next round. Hit me with your finest :)

P.S. I'll probably add config options for enabling/disabling every service in future, because right now we are running the so called `fullstack` server with every service supported by ocis. I think it is fine for now, because settings example gives all the values that are necessary, but further useability and/or customizability for distributed deployment will certainly help. That can wait though, but let me know what you think.
