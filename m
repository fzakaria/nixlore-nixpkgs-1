From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nebula: add reload support to module
Date: Tue, 08 Apr 2025 00:40:31 +0000
Message-ID: <396898.c2784942279@nixpkgs.nixlore.dev>
In-Reply-To: <396898@nixpkgs.nixlore.dev>
References: <396898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396898#issuecomment-2784942279
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Curious, does this actually work? We pass a store path to the config file, so reload would just load the same config file...
