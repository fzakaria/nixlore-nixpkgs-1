From: "ToasterUwU" <ToasterUwU@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pyfa: init at 2.60.1
Date: Sun, 15 Sep 2024 13:05:22 +0000
Message-ID: <314934.r2305357799@nixpkgs.nixlore.dev>
In-Reply-To: <314934@nixpkgs.nixlore.dev>
References: <314934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314934#pullrequestreview-2305357799
X-GitHub-Login: ToasterUwU
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Builds fine, starts fine, but then crashes with the following error message after just a few seconds. Looks like a missing dependency at first glance.

`** (pyfa.py:37703): ERROR **: 15:02:36.485: Unable to spawn a new child process: Failed to spawn child process “/usr/lib/x86_64-linux-gnu/webkit2gtk-4.0/WebKitNetworkProcess” (No such file or directory)`
