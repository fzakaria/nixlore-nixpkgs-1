From: "pinpox" <pinpox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ente-web: init at 0.9.5
Date: Wed, 10 Jul 2024 12:54:05 +0000
Message-ID: <325824.c2220438930@nixpkgs.nixlore.dev>
In-Reply-To: <325824@nixpkgs.nixlore.dev>
References: <325824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325824#issuecomment-2220438930
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hey folks, in the [self-hosting guide](https://help.ente.io/self-hosting/) from ente.io. The api-endpoint is set as an environment variable during `yarn dev` and thus during build time. I haven't seen the environment-variable in your PR. Do you set the api-endpoint after build-time?

You can set the endpoint you want to use in the frontend manually by clicking 7 times on the login image (unlocks the setting). But you are right, it would be nice to be able to set it at build time, I just don't know what the best way would be of making that configurable. Maybe let it default to `localhost:8080` and add an override if the user want's to set it?
