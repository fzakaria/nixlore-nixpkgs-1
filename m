From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] monophony: init at 2.3.0
Date: Mon, 30 Oct 2023 00:13:49 +0000
Message-ID: <263242.c1784287168@nixpkgs.nixlore.dev>
In-Reply-To: <263242@nixpkgs.nixlore.dev>
References: <263242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263242#issuecomment-1784287168
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Henry-Hiles no need to worry about it. I believe it's a script that gets run every so often, which checks how many people has approved a PR. If any changes has happened in between the approval and the current, the script will not consider it approved in the current state, no matter how insignificant the change is.
