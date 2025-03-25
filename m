From: "ToasterUwU" <ToasterUwU@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trakkr: init at 0.1.7
Date: Tue, 25 Mar 2025 17:27:04 +0000
Message-ID: <386708.r2714600392@nixpkgs.nixlore.dev>
In-Reply-To: <386708@nixpkgs.nixlore.dev>
References: <386708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386708#pullrequestreview-2714600392
X-GitHub-Login: ToasterUwU
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Not sure how much you as the packager can do about this, but this program doesnt work at all currently. 

I get a blank window, and error messages that it couldnt access the paths to use the game journal. But that path seems to be either kinda hardcoded or detected wrongly. 

For me it tries to check in `/home/aki/Saved Games/Frontier Developments/Elite Dangerous` which is the home of my user, followed by the path like it wold be on windows, but that obviously doesnt exist like that on Linux.

If this isnt fixable with packaging alone, please make an issue upstream.
