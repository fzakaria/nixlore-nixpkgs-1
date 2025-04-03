From: "sdht0" <sdht0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: activitywatch: newer xlib dependency causing process to fail
Date: Thu, 03 Apr 2025 22:08:34 +0000
Message-ID: <395872.c2777102451@nixpkgs.nixlore.dev>
In-Reply-To: <395872@nixpkgs.nixlore.dev>
References: <395872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/395872#issuecomment-2777102451
X-GitHub-Login: sdht0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Possible solution is to patch in https://github.com/python-xlib/python-xlib/pull/242
