From: "axelkar" <axelkar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anytype: Minor fixes to .desktop file
Date: Tue, 20 May 2025 13:07:14 +0000
Message-ID: <408735.c2894343255@nixpkgs.nixlore.dev>
In-Reply-To: <408735@nixpkgs.nixlore.dev>
References: <408735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408735#issuecomment-2894343255
X-GitHub-Login: axelkar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The application ID helps the shell associate a connected Wayland application with a .desktop file. I modified the name to be byte-for-byte equal to the app ID from Wayland.

The app ID for Anytype, exposed via Wayland, is currently `anytype`, not `coop.any.anytype` or something like that.
