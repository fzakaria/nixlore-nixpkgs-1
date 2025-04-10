From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boost188: init at 1.88.0
Date: Thu, 10 Apr 2025 17:58:23 +0000
Message-ID: <397759.c2794707634@nixpkgs.nixlore.dev>
In-Reply-To: <397759@nixpkgs.nixlore.dev>
References: <397759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397759#issuecomment-2794707634
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Either target the staging branch or refactor to not be a mass rebuild. (Adding a new unused boost version shouldn't require mass rebuild.)
