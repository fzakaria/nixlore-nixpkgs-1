From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libeufin: 0.13.0 -> 0.14.8
Date: Mon, 28 Apr 2025 21:42:23 +0000
Message-ID: <396776.c2836794266@nixpkgs.nixlore.dev>
In-Reply-To: <396776@nixpkgs.nixlore.dev>
References: <396776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396776#issuecomment-2836794266
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Darwin failure looks like the usual Gradle issue affecting almost all packages in the sandbox. Try `sandbox = false`
