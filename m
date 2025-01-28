From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Modular services
Date: Tue, 28 Jan 2025 05:50:59 +0000
Message-ID: <372170.c2617949104@nixpkgs.nixlore.dev>
In-Reply-To: <372170@nixpkgs.nixlore.dev>
References: <372170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372170#issuecomment-2617949104
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not sure how service composition is a simpler design decision than deciding under which attributes to put config file content options and the generated text of the config files. Moreover, I would expect the lack of guidelines on multi-service interaction to result in people doing composition completely outside the service definitions, while lack on guidelines on config files is likely to result in proliferation of the current non-composable practices.
