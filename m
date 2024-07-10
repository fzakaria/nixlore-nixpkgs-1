From: "supermomme" <supermomme@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ente-web: init at 0.9.5
Date: Wed, 10 Jul 2024 12:51:05 +0000
Message-ID: <325824.c2220433010@nixpkgs.nixlore.dev>
In-Reply-To: <325824@nixpkgs.nixlore.dev>
References: <325824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325824#issuecomment-2220433010
X-GitHub-Login: supermomme
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey folks,
in the [self-hosting guide](https://help.ente.io/self-hosting/) from ente.io. The api-endpoint is set as an environment variable during `yarn dev` and thus during build time. I haven't seen the environment-variable in your PR. Do you set the api-endpoint after build-time?
