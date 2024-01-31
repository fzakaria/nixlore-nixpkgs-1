From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lomiri.lomiri-ui-toolkit: Fix compatibility with versioned QML import paths
Date: Wed, 31 Jan 2024 12:38:47 +0000
Message-ID: <285120.c1919027201@nixpkgs.nixlore.dev>
In-Reply-To: <285120@nixpkgs.nixlore.dev>
References: <285120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285120#issuecomment-1919027201
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`lomiri.lomiri-terminal-app` (the only currently-merged graphical user of this) stops complaining about the default theme missing, so this appears to fix the issue.
