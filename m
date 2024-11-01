From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] objection: init at 1.11.0-unstable-2024-09-13
Date: Fri, 01 Nov 2024 18:28:17 +0000
Message-ID: <347930.r2410661769@nixpkgs.nixlore.dev>
In-Reply-To: <347930@nixpkgs.nixlore.dev>
References: <347930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347930#pullrequestreview-2410661769
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

`objection signapk /tmp/app-release.apk` does not work out of the box. It would be good to wrap the program to have aapt & co. in PATH
