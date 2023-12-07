From: "Arjun31415" <Arjun31415@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-desktop: Added update script
Date: Thu, 07 Dec 2023 10:00:14 +0000
Message-ID: <272645.c1845038492@nixpkgs.nixlore.dev>
In-Reply-To: <272645@nixpkgs.nixlore.dev>
References: <272645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272645#issuecomment-1845038492
X-GitHub-Login: Arjun31415
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There seems to be only 1 issue. The version for latest release is got from github release page https://github.com/signalapp/Signal-Desktop/releases/ . But the app (.deb) is got from `updates.signal.org`. So it might take some time for the new `.deb` file to be available for download after a new release.

The alternative is to package an electron app
