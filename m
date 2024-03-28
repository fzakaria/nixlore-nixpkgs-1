From: "liarokapisv" <liarokapisv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] juce: enable extras (includes Projucer)
Date: Thu, 28 Mar 2024 12:39:48 +0000
Message-ID: <288898.c2025091118@nixpkgs.nixlore.dev>
In-Reply-To: <288898@nixpkgs.nixlore.dev>
References: <288898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288898#issuecomment-2025091118
X-GitHub-Login: liarokapisv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should I perhaps avoid adding the other extra programs in the derivation and just include Projucer?
Also, I think instead of making the Projucer optional, it is instead better to add multiple-output derivation support. 
Any thoughts?
