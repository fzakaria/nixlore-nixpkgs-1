From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] josm: build from source instead of .jar files
Date: Fri, 11 Dec 2026 22:20:44 +0000
Message-ID: <596297.c7636799718@nixpkgs.nixlore.dev>
In-Reply-To: <596297@nixpkgs.nixlore.dev>
References: <596297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596297#issuecomment-7636799718
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It would break the script, yes. Probably a native dependency is only fetched for each platform. I don't know how to fix that with ivy...
