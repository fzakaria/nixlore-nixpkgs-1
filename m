From: "zlepper" <zlepper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jetbrains.addPlugins: not allowed to refer to input path
Date: Mon, 16 Jun 2025 09:27:06 +0000
Message-ID: <417137.c2975771022@nixpkgs.nixlore.dev>
In-Reply-To: <417137@nixpkgs.nixlore.dev>
References: <417137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/417137#issuecomment-2975771022
X-GitHub-Login: zlepper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, the issue is now occurring due to https://github.com/NixOS/nixpkgs/pull/409655 as that needs to keep the .sh file around to avoid breaking remote-dev-server which calls the .sh file.
