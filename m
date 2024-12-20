From: "ankhers" <ankhers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] elixir_1_18: init at 1.18.0
Date: Fri, 20 Dec 2024 17:37:23 +0000
Message-ID: <366645.c2557442450@nixpkgs.nixlore.dev>
In-Reply-To: <366645@nixpkgs.nixlore.dev>
References: <366645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366645#issuecomment-2557442450
X-GitHub-Login: ankhers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After having some conversation in the EEF [build-and-packaging](https://the-eef.slack.com/archives/CUQVCA5K8/p1734704285632509) slack channel as well as taking conversation in the PR into consideration, I have decided to bump the default Elixir version to 1.18 as well in this PR.

I will also be making another PR later today that will bump the Erlang version to 27. I will make sure to mention this conversation in the PR in order to (hopefully) make it easier to find.

I would still like to coordinate a conversation around what our update policy should actually look like in regards to bumping the default BEAM languages versions going forward. I will be hosting this conversation on the Nix forums. If anyone that comes across this conversation would like to have a say in our policy for updating Elixir and Erlang versions, please join in and make yourself heard. I will also be posting about this on the Erlang and Elixir forums in order to get a wider audience to be able to see it. You can find that conversation [here](https://discourse.nixos.org/t/beam-language-update-policy/57682).

@Sgiath I can put up another PR later today to remove any versions of Elixir and Erlang that are currently unsupported. Thank you for pointing that out. It has unfortunately been on my todo list for quite some time.
