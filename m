From: "Taverius" <Taverius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vmagent fails to build if the configuration contains environment variables
Date: Wed, 29 Jan 2025 22:59:09 +0000
Message-ID: <367447.c2623093126@nixpkgs.nixlore.dev>
In-Reply-To: <367447@nixpkgs.nixlore.dev>
References: <367447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/367447#issuecomment-2623093126
X-GitHub-Login: Taverius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was searching for a reference on how to translate promscrape YAML into Nix JSONObject - we could really do with an example in the description of the option, by the way, because I was stumped for a while - transitioning from grafana alloy.

In the meantime, should anyone land here who is not too familiar with prom scrape configs, every option to define a confidential authorization string - passwords, tokens, etc. - also has a corresponding `<auth>_file` version, docs: https://docs.victoriametrics.com/sd_configs/#http-api-client-options
