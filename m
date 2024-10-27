From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] disnix-web-service: rename from DisnixWebService
Date: Sun, 27 Oct 2024 20:30:52 +0000
Message-ID: <320264.c2440164947@nixpkgs.nixlore.dev>
In-Reply-To: <320264@nixpkgs.nixlore.dev>
References: <320264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320264#issuecomment-2440164947
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~Do not merge this package, there are some weird things about the result that make me believe it doesn't even work (lack of a `DISNIX_SOAP_HOME` for example, which is critical for the app).~~

Invalid, though I think we can probably de-duplicate having an `env` and using `substituteInPlace` into only the `substituteInPlace`. `env` won't propagate outside the builder anyways so it's useless for usage after build.
