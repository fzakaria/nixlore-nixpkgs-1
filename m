From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Update octoprint plugins
Date: Thu, 15 Aug 2024 11:52:43 +0000
Message-ID: <319931.c2291134376@nixpkgs.nixlore.dev>
In-Reply-To: <319931@nixpkgs.nixlore.dev>
References: <319931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319931#issuecomment-2291134376
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just tested all your plugins locally in a vm with octoprint:

- `mqttchambertemperature` fails to load due to `No module named jsonpath_ng`

The rest build and run as expected :+1: 
Maybe you have another look at `mqttchambertemperature` ?
