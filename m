From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] profiles/hardened: deprecate profile
Date: Wed, 18 Mar 2026 23:37:59 +0000
Message-ID: <383438.c4086327427@nixpkgs.nixlore.dev>
In-Reply-To: <383438@nixpkgs.nixlore.dev>
References: <383438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383438#issuecomment-4086327427
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we should probably make this a `mkRemovedOptionModule` rather than adding a warning (since currently users will get a non‐hardened‐profile configuration and might even auto‐update to one without seeing the warning). Other than that it LGTM as nominal profile maintainer.
