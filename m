From: "EsAu79p" <EsAu79p@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aw-watcher-window-wayland: fix version of rustc-serialize
Date: Thu, 09 May 2024 15:58:22 +0000
Message-ID: <310125.c2102949215@nixpkgs.nixlore.dev>
In-Reply-To: <310125@nixpkgs.nixlore.dev>
References: <310125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310125#issuecomment-2102949215
X-GitHub-Login: EsAu79p
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running Phosh was not the issue but `aw-watcher-window-wayland` just panicked on my system when running Phosh (basically same setup).

If `aw-watcher-window-wayland` works then the `aw-watcher-window_<hostname>` bucket should contain events which are not all unknown.

To check this go to the [activitywatch timeline](http://localhost:5600/) . If you can not start a browser in Phosh you can also try to query with `aw-client`.

`aw-client buckets` will list the buckets known to the server.  If you query `aw-client events aw-watcher-window_<hostname>` and get events in return which make sense then the program works like usual.
