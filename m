From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Let the CI check for proper file permissions (specifically the execute bit)
Date: Thu, 17 Apr 2025 08:39:37 +0000
Message-ID: <399344.c2812193416@nixpkgs.nixlore.dev>
In-Reply-To: <399344@nixpkgs.nixlore.dev>
References: <399344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/399344#issuecomment-2812193416
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think CI currently checks. Ideally it would be added to one of the existing CI runs, maybe the EditorConfig workflow?
