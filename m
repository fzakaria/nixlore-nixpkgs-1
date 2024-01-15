From: "MDM23" <MDM23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] surrealist: init at 1.11.5
Date: Mon, 15 Jan 2024 09:47:45 +0000
Message-ID: <271496.c1891742664@nixpkgs.nixlore.dev>
In-Reply-To: <271496@nixpkgs.nixlore.dev>
References: <271496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271496#issuecomment-1891742664
X-GitHub-Login: MDM23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm currently working on packaging version 1.11.2. Surrealist embeds a pre-compiled wasm library (its source is located under [src-embed](https://github.com/StarlaneStudios/Surrealist/tree/6275e6b2a95c01c895a187aa850cb0810e4a8529/src-embed)). Those artifacts used to be shipped in the repository but they have been removed in the new version. It is now done as an extra build step.
