From: "DashieTM" <DashieTM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyprdock: init at 0.4.3
Date: Sun, 08 Jun 2025 13:29:15 +0000
Message-ID: <411193.c2954080126@nixpkgs.nixlore.dev>
In-Reply-To: <411193@nixpkgs.nixlore.dev>
References: <411193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411193#issuecomment-2954080126
X-GitHub-Login: DashieTM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The default scale is based on the command defined in the config file. (But you are correct that this should preferably be taken from the current scale instead)
As for the switching itself not working. What exactly did you test? Internal/external only? If you found something specific, feel free to open an issue upstream.
