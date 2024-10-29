From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The cause of reproducibility problem of bazel build in jaxlib
Date: Tue, 29 Oct 2024 08:02:34 +0000
Message-ID: <321920.c2443505218@nixpkgs.nixlore.dev>
In-Reply-To: <321920@nixpkgs.nixlore.dev>
References: <321920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/321920#issuecomment-2443505218
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> any news on that ?

Is it currently failing ?

The plan anyway is to update the `jax` package to the latest version.
Unfortunately, they have changed a lot of things and I have not managed to account for them yet.
I don't know if the update will change anything related to this specific issue though.

draft PR: https://github.com/NixOS/nixpkgs/pull/318995
