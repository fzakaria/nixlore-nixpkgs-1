From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] objection: init at 1.11.0-unstable-2024-09-13
Date: Tue, 26 Nov 2024 13:21:42 +0000
Message-ID: <347930.c2500790041@nixpkgs.nixlore.dev>
In-Reply-To: <347930@nixpkgs.nixlore.dev>
References: <347930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347930#issuecomment-2500790041
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Another thing to mention, is that now when using android build-tools it is necessary to accept the license either through nixpkgs configuration or through environment variables:

That is a bit unfortunate. OTOH if the package simply does not work without those tools, we will have to do it like this.
