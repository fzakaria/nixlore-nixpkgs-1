From: "Henry-Hiles" <Henry-Hiles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/livekit: init, nixos/lk-jwt-service: init
Date: Sun, 20 Apr 2025 20:36:52 +0000
Message-ID: <399627.c2817330358@nixpkgs.nixlore.dev>
In-Reply-To: <399627@nixpkgs.nixlore.dev>
References: <399627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399627#issuecomment-2817330358
X-GitHub-Login: Henry-Hiles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright I made some increadibly simple ones, going to push. I made them this simple since I believe `livekit` and `lk-jwt-service` already have tests written by element / livekit, which are run by the package. Therefore, I only need to check if the module is working, so I just check if I can `curl` the correct port, to know if the service is running. My only question is, do the tests go in the same commit as the service or a separate one? What should I name it, if seperate
