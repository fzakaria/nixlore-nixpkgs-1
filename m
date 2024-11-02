From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] The OracleJDK Dehaunting
Date: Sat, 02 Nov 2024 02:58:44 +0000
Message-ID: <353043.c2452820607@nixpkgs.nixlore.dev>
In-Reply-To: <353043@nixpkgs.nixlore.dev>
References: <353043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353043#issuecomment-2452820607
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@techknowlogick I see that you’ve made changes to the Atlassian packages recently – the NixOS module says that Atlassian only support the Oracle JDK, but reference a bug that appears to be related to some regex parsing issue of the `java -version` output? It seems like our OpenJDK packages should work fine with that, but also our Oracle JDK packages haven’t been updated since 2021(!!) and since they’re just builds of OpenJDK with a weird/bad licence, it seems like substituting our Nixpkgs‐built OpenJDKs should be fine. Just wanted to check that you think this should be fine, as I have no way of testing the modules.
