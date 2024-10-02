From: "dylanmtaylor" <dylanmtaylor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-workspaces: 4.7.0.4312 -> 2024.8.5191
Date: Wed, 02 Oct 2024 16:20:18 +0000
Message-ID: <344875.c2389085544@nixpkgs.nixlore.dev>
In-Reply-To: <344875@nixpkgs.nixlore.dev>
References: <344875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344875#issuecomment-2389085544
X-GitHub-Login: dylanmtaylor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, looking through this, I see that in the share/glib-2.0/schemas/com.amazon.workspacesclient.gschema.xml, the schemas in question are present. I tried building with  wrapGAppsHook4 as a native build input and that isn't working right. From what I understand it needs to be in the XDG_DATA_DIRS env variable.
