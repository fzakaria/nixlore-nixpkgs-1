From: "jackwilsdon" <jackwilsdon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] janus-gateway: fix build, 1.2.3 -> 1.2.4
Date: Sun, 20 Oct 2024 22:41:56 +0000
Message-ID: <350103.c2425266822@nixpkgs.nixlore.dev>
In-Reply-To: <350103@nixpkgs.nixlore.dev>
References: <350103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350103#issuecomment-2425266822
X-GitHub-Login: jackwilsdon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't really know how to test it sorry - it's depended upon by `ustreamer` (which I use), but I don't use the `janus-gateway` integration.

I did manage to get it to start  a web server with your changes using this sample configuration: https://github.com/meetecho/janus-gateway/blob/b092e3d342c997e45dd3918952ea7d638b921e1e/conf/janus.transport.http.jcfg.sample
