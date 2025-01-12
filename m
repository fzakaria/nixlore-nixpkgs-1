From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] godot3: fix PIE hardening
Date: Sun, 12 Jan 2025 14:00:32 +0000
Message-ID: <370627.c2585746323@nixpkgs.nixlore.dev>
In-Reply-To: <370627@nixpkgs.nixlore.dev>
References: <370627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370627#issuecomment-2585746323
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

PR updated to fix the build issue instead of disabling PIE.
This seems to be a common error so I've added the error message + fix to the tracking issue.
