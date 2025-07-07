From: "DavHau" <DavHau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] patch-shebangs.sh: fix for macos sandbox
Date: Mon, 07 Jul 2025 06:27:36 +0000
Message-ID: <414448.c3043627961@nixpkgs.nixlore.dev>
In-Reply-To: <414448@nixpkgs.nixlore.dev>
References: <414448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414448#issuecomment-3043627961
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So I'm pretty sure this broke every single Erlang thing, because they are effectively zip files with a shebang, and going through bash strings ends up corrupting them. We should probably just use a temporary file in /tmp or something.

Working on a fix now.
