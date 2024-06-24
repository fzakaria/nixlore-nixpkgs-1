From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome: many apps don't react at ctrl+backspace
Date: Mon, 24 Jun 2024 08:50:45 +0000
Message-ID: <320799.c2185956520@nixpkgs.nixlore.dev>
In-Reply-To: <320799@nixpkgs.nixlore.dev>
References: <320799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/320799#issuecomment-2185956520
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like it is this upstream issue: https://gitlab.gnome.org/GNOME/gtk/-/issues/570

According the comments, a fix should be trivial so I opened a MR attempting it: https://gitlab.gnome.org/GNOME/gtk/-/merge_requests/7378

Will test it shortly. **Edit:** Appears to work.
