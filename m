From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Setting dconf num-workspaces does nothing
Date: Tue, 30 Apr 2024 16:06:55 +0000
Message-ID: <307965.c2085798321@nixpkgs.nixlore.dev>
In-Reply-To: <307965@nixpkgs.nixlore.dev>
References: <307965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/307965#issuecomment-2085798321
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GSettings and dconf are strongly typed. The GSettings schema expects some kind of integer but the dconf database contains a string so GSettings will consider the value to be a junk and fall back to the default.
