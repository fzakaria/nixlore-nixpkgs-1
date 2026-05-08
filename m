From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "qtcreator: add missing gtk3 gsettings-schemas"
Date: Fri, 08 May 2026 08:18:56 +0000
Message-ID: <422865.c4404865992@nixpkgs.nixlore.dev>
In-Reply-To: <422865@nixpkgs.nixlore.dev>
References: <422865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422865#issuecomment-4404865992
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Because this was never a dependency of Qt Creator, it is a dependency (somewhat) of the GTK platform theme for Qt, and it would have to be added to _every_ Qt app, or the platform theme needs to be fixed.
