From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jshelter: init at 0.18
Date: Thu, 27 Jun 2024 15:00:31 +0000
Message-ID: <322934.r2145667869@nixpkgs.nixlore.dev>
In-Reply-To: <322934@nixpkgs.nixlore.dev>
References: <322934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322934#pullrequestreview-2145667869
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

PR is still draft since we're trying to package it for the latest release (`0.18`) but that has some node dependencies that need to be fetched prior to the build. See [`wasm/`](https://pagure.io/JShelter/webextension/blob/30aac1f497eb40337c593f98b4d5a57ae97a3fd6/f/wasm) in the upstream repo.
