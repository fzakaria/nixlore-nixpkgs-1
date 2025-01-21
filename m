From: "viperML" <viperML@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geteduroam-cli: init at 0.4
Date: Tue, 21 Jan 2025 10:25:33 +0000
Message-ID: <374524.c2604316250@nixpkgs.nixlore.dev>
In-Reply-To: <374524@nixpkgs.nixlore.dev>
References: <374524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374524#issuecomment-2604316250
X-GitHub-Login: viperML
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My idea is that users that don't want to pull the GUI don't need to. For simplicity, I didn't want to do both, but if you want, might aswell do it now.

The question is how do we structure the 2 packages. I guess as you say, a `withGui` override, ans then expose from the toplevel `geteduroam-cli` and `geteduroam` (cli+gui?)
