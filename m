From: "Hitori-Laura" <Hitori-Laura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] weather-fetch: init at 1.0.0
Date: Mon, 02 Jun 2025 12:26:34 +0000
Message-ID: <413215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413215
X-GitHub-Login: Hitori-Laura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Title: weather-fetch: init at 1.0.0

Description:

This PR adds weather-fetch, a simple command-line tool that retrieves and displays current weather information for a specified location. It's useful for users who prefer accessing weather data directly from the terminal.

Package Details:

    Homepage: https://gitlab.com/laura.sorgente09/weather-fetch

    License: MIT

    Dependencies: python3, colorama, geocodes. requests

Usage:

After installation, you can use weather-fetch as follows:

weather-fetch 

This command will display the current weather information for the fetched location of the user based on ip

Feel free to adjust this template to better fit the specifics of your package. If you have any further questions or need assistance with the PR process, don't hesitate to ask!

---
GitHub: https://github.com/NixOS/nixpkgs/pull/413215
base-commit: a09d57a6634396ca52fe3a951ba8e824d2fe2b2d
