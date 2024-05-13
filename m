From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Planify crash on task completion
Date: Mon, 13 May 2024 11:38:24 +0000
Message-ID: <311295.c2107346621@nixpkgs.nixlore.dev>
In-Reply-To: <311295@nixpkgs.nixlore.dev>
References: <311295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/311295#issuecomment-2107346621
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the issue. Looks like it crashes when doing `Gtk.MediaFile.for_resource ("/io/github/alainm23/planify/success.ogg");`.
