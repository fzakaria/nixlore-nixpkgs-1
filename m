From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/{vwifi,kismet}: init modules
Date: Fri, 14 Feb 2025 20:44:07 +0000
Message-ID: <380819.c2660228408@nixpkgs.nixlore.dev>
In-Reply-To: <380819@nixpkgs.nixlore.dev>
References: <380819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380819#issuecomment-2660228408
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`error: A definition for option 'nodes.monitor.services.kismet.settings.apspoof' is not of type '(attribute set of list of attribute set of (signed integer or floating point number or boolean or string or list of (signed integer or floating point number or boolean or string))) or attribute set of attribute set of (signed integer or floating point number or boolean or string or list of (signed integer or floating point number or boolean or string)) or list of attribute set of (signed integer or floating point number or boolean or string or list of (signed integer or floating point number or boolean or string)) or attribute set of (signed integer or floating point number or boolean or string or list of (signed integer or floating point number or boolean or string)) or list of (signed integer or floating point number or boolean or string or list of (signed integer or floating point number or boolean or string)) or list of (signed integer or floating point number or boolean or string) or signed integer or floating point number or boolean or string'.`

I should probably make the typechecking error messages a little better.. 

Edit: fixed  (now just displays "Kismet config stanza")
