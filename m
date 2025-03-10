From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox: AI Chatbot is enabled by default on firefox 136.0
Date: Mon, 10 Mar 2025 11:28:31 +0000
Message-ID: <388658.c2710269616@nixpkgs.nixlore.dev>
In-Reply-To: <388658@nixpkgs.nixlore.dev>
References: <388658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/388658#issuecomment-2710269616
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is literally the first feature they point out in https://www.mozilla.org/en-US/firefox/136.0/releasenotes/, and it is not part of a staged rollout.

That being said, you need to log in with one of the services for the feature to become active/useful. You can disable this feature entirely by disabling `browser.ml.chat.enabled` in `about:config`.
