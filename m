From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ollama: move `loadModels` script into a separate service
Date: Thu, 15 Aug 2024 17:15:45 +0000
Message-ID: <334903.c2291755174@nixpkgs.nixlore.dev>
In-Reply-To: <334903@nixpkgs.nixlore.dev>
References: <334903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334903#issuecomment-2291755174
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wondering if we could instead call the API in `ExecStartPost`, which would prevent delaying the startup of ollama.

https://github.com/ollama/ollama/blob/main/docs/api.md#pull-a-model
